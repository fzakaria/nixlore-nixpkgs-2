From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: misc updates
Date: Sun, 02 Jan 2022 13:24:21 +0000
Message-ID: <153206.rc777210457@nixpkgs.nixlore.dev>
In-Reply-To: <153206.patch.9abfc5e300b8@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev> <153206.patch.9abfc5e300b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206#discussion_r777210457
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1015,13 +1028,6 @@
>      "vendorSha256": null,
>      "version": "2.0.2"
>    },
> -  "vthunder": {

It still exists but it redirects to `thunder` and we'd need to override the build to get it to work as `vthunder`.
