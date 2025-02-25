From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Tue, 25 Feb 2025 15:59:20 +0000
Message-ID: <236590.c2682490431@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-2682490431
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned before, buildFHSEnv is not a security boundary, so this is a WONTFIX.

You could argue that bottles could have its sandboxing besides of buildFHSEnv that provides a security boundary but that is not what this issue description ostensibly is about.

(Edit: I've adjusted the title to more closely represent what is discussed in this issue. Feel free to open another issue on adding sandboxing to bottles specifically (or Nixpkgs apps in general) that is independent of buildFHSEnv.)
