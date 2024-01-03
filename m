From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 03 Jan 2024 15:05:09 +0000
Message-ID: <234651.rc1440558072@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1440558072
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> +# Fixed-point arguments of build helpers {#chap-build-helpers-finalAttrs}
> +
> +As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +A build helper like this is said to accept **fixed-point arguments**.

FWIW, the documentation currently calls those functions “explicitly recursive attribute sets” rather than “fixed-point functions/arguments.”  I believe it would be better to be consistent, whichever term is prefered.

Of course, the prefered wording should be uniformized across the documentation (or at least across the new text in this PR)
