From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Tue, 24 May 2022 10:18:48 +0000
Message-ID: <173520.c1135723203@nixpkgs.nixlore.dev>
In-Reply-To: <173520@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#issuecomment-1135723203
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine but output has multiple wrappers.

```
❯ ls -a /nix/store/zxi8vlhvwmjrcziqdc9al9hd3ks6x88q-curtail-1.3.0/bin/
.  ..  curtail  .curtail-wrapped  .curtail-wrapped_  ..curtail-wrapped-wrapped  ...curtail-wrapped-wrapped-wrapped
```
