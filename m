From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 23:55:52 +0000
Message-ID: <149731.rc765332781@nixpkgs.nixlore.dev>
In-Reply-To: <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev> <149731.patch.95a04f7c56f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#discussion_r765332781
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -0,0 +1,316 @@
> [...]
> +    parser.add_argument("--libs", nargs="*",
> +        help="Paths where libraries are searched for.")
> +    parser.add_argument("--runtimeDependencies", nargs="*",
> +        help="Paths whose 'lib' dir will be added unconditionally to the runtime path of executables.")
> +
> +    args = parser.parse_args()
> +    print("automatically fixing dependencies for ELF files")
> +    pprint.pprint(vars(args))

Leftover from debugging?
