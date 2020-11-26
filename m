From: "wayofthepie" <wayofthepie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 11:08:34 +0000
Message-ID: <105007.c734234770@nixpkgs.nixlore.dev>
In-Reply-To: <105007@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#issuecomment-734234770
X-GitHub-Login: wayofthepie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at existing `md` files there and they are all very different. One question, should the anchors be prefixed to prevent clashes when later combined? The docbook version did not do this. The php section, which uses markdown does this:
```markdown
# PHP {#sec-php}

## User Guide {#ssec-php-user-guide}
```
All anchors are prefixed with `#ssec-php`.
