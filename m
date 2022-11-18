From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 18 Nov 2022 02:27:32 +0000
Message-ID: <194345.rc1025926548@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1015921633@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1015921633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1025926548
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,32 @@
> [...]
> +
> +# Copy the resulting directory to "host2"
> +host2> nix-build -A hello '<nixpkgs>' \
> +  --option require-sigs false \
> +  --option trusted-substituters file:///path/to/binary-cache \
> +  --option substituters file:///path/to/binary-cache
> +/nix/store/gl5a41azbpsadfkfmbilh9yk40dh5dl0-hello-2.12.1
> +```

Okay, I applied this -- not sure why you're mixing in four-space code blocks since AFAIK those are identical to fenced code blocks. I'm going to change those back to normal fenced blocks.
