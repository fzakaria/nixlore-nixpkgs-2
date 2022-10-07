From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nothing to see here] lib: Add functionInfo
Date: Fri, 07 Oct 2022 21:56:50 +0000
Message-ID: <194992.rc990521381@nixpkgs.nixlore.dev>
In-Reply-To: <194992.patch.5f70c5095287@nixpkgs.nixlore.dev>
References: <194992@nixpkgs.nixlore.dev> <194992.patch.5f70c5095287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194992#discussion_r990521381
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -442,6 +442,67 @@ rec {
> [...]
> +      }
> +  */
> +  functionInfo = f:
> +    let
> +      function = getFunction f;
> +      xmlString = builtins.toXML function;
> +      builtinString = "<?xml version='1.0' encoding='utf-8'?>\n<expr>\n  <unevaluated />\n</expr>\n";
> +      argumentRegex = "<\\?xml version='1.0' encoding='utf-8'\\?>\n<expr>\n  <function>\n    <varpat name=\"(.*)\" />\n  </function>\n</expr>\n";

:O

I'll see myself out.
