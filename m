From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 06:38:20 +0000
Message-ID: <162063.c1053937828@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1053937828
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh, I didn't realize the syntax also allowed multiple files on different lines before the block opening bracket. Since both appear to work do you see a reason we should switch to that, or is the current behaviour good for you?

This option is easier to read, for example for debugging.
```
"file1"
"file2"
{
daily
rotate 20
}
```

I will check the config later.
