From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 18:01:01 +0000
Message-ID: <120084.c824251755@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824251755
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon What I can gather from your output, specifically this
```
(signal: 7, SIGBUS: access to undefined memory)
```
is that the command has some kind of problem with memory. Though I'm not sure what specifically. People with more experience in Rust may be able to help us. Or it may be like you said, a problem with your build machine. Try building on another computer if you can.

@r-rmcgibbo It looks like ofborg also failed to build on `aarch64-linux`. It will be resolved upstream (hopefully).
