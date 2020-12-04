From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Fri, 04 Dec 2020 14:47:54 +0000
Message-ID: <105796.rc536151739@nixpkgs.nixlore.dev>
In-Reply-To: <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev> <105796.patch.d3a6a124cf1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#discussion_r536151739
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/firefox.section.md b/doc/builders/packages/firefox.section.md
> @@ -38,3 +39,12 @@ The `wrapFirefox` function allows to pass policies, preferences and extension th
>    };
>  }
>  ```
> +
> +If `enableExtraExtensions = true` then all manually installed addons will be uninstalled from your browser profile.

This option sounds reverse to me. Enabling extra extensions sounds like it is in addition to those that I've already installed in my profile. Setting this to false sounds like it will only allow those that have been declared here.
