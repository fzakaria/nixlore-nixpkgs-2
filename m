From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratos: 0.9.0-alpha.3 -> 0.10.1
Date: Thu, 28 Jul 2022 09:53:50 +0000
Message-ID: <176755.rc932017336@nixpkgs.nixlore.dev>
In-Reply-To: <176755.patch.dae24930c7e4@nixpkgs.nixlore.dev>
References: <176755@nixpkgs.nixlore.dev> <176755.patch.dae24930c7e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176755#discussion_r932017336
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -308,6 +308,16 @@
>            <literal>services.redis.servers.&lt;name&gt;.save = []</literal>
>            instead of using the Redis default.
>          </para>
> +       </listitem>

These are one space too indented, that's why the checks are failing.
