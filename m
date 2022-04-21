From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Thu, 21 Apr 2022 06:50:09 +0000
Message-ID: <168012.rc854840298@nixpkgs.nixlore.dev>
In-Reply-To: <168012.patch.9823f36c0c2a@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev> <168012.patch.9823f36c0c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#discussion_r854840298
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -55,6 +55,11 @@ trim_trailing_whitespace = unset
>  [*.lock]
>  indent_size = unset
>  
> +# trailing whitespace is an actual syntax element of classic Markdown/
> +# CommonMark to enforce a line break
> +[**.md]

We don't need to match path separators at the top level so we only need one `*`, consistent with the others above it.

```suggestion
[*.md]
```
