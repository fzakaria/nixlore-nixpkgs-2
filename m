From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a Readme in `lib`
Date: Tue, 18 Jul 2023 13:21:46 +0000
Message-ID: <244044.rc1266767236@nixpkgs.nixlore.dev>
In-Reply-To: <244044.rc1265954088@nixpkgs.nixlore.dev>
References: <244044@nixpkgs.nixlore.dev> <244044.rc1265954088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244044#discussion_r1266767236
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -0,0 +1,72 @@
> [...]
> +tests/sources.sh
> +
> +# Run the lib.filesystem tests
> +tests/filesystem.sh
> +
> +# Run the lib.path property tests
> +path/tests/prop.sh
> +```

I think the loss of convenience due to the indirection outweighs the duplication, because this info doesn't change often.
