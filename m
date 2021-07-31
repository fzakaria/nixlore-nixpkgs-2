From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-07-12 -> 2021-07-26
Date: Sat, 31 Jul 2021 15:24:45 +0000
Message-ID: <131502.c890364342@nixpkgs.nixlore.dev>
In-Reply-To: <131502@nixpkgs.nixlore.dev>
References: <131502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131502#issuecomment-890364342
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>   The vscode extension still doesn't build.
>>    Log: https://gist.github.com/oxalica/42c2ab9431dd592fe9f5181c80b16a19
>
>Did it build before this update?

I'm on 67efb9a7634a38e9b9de27064146bb1aee9770af. The error message seems weird. I'm not sure what's happening.

Here is the derivation path.
```
repo/fork/nixpkgs ((67efb9a7634...)) > nix build -f . vscode-extensions.matklad.rust-analyzer -vL
building '/nix/store/sv26adzmwmw3zsr7mvhw6g0sm6lvj682-rust-analyzer-0.4.0-dev.drv'...
```

**EDIT:** Sorry, I misread something. Yes. Before this commit, it builds.
