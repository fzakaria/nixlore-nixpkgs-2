From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Tue, 11 Apr 2023 11:59:27 +0000
Message-ID: <221129.c1503197704@nixpkgs.nixlore.dev>
In-Reply-To: <221129@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#issuecomment-1503197704
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, from the technical side, I have no further objections.

I am however unsure whether we want this kernel in Nixpkgs. I appreciate OSS projects getting themselves packaged but I do not yet see a "real" project here. There is no project page, no community around the project (AFAICT), no reputation, the sunlight kernel is packaged in no other repository I know of and I haven't heard of it before either. Those facts alone don't disqualify it from being a project but they do make me question whether it should be included in an "official" repository such as Nixpkgs.

I personally think the sunlight kernel would be better fit in a user repo such as the AUR or our [NUR](https://github.com/nix-community/NUR) until it has matured a bit. 

Do not get me wrong, I am not opposed to its inclusion and there is no policy against it that I know of, I just don't feel like it really belongs to an official repo just yet.

If someone else makes the call to include it, I will not object but I do not approve either.
