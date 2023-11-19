From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Sun, 19 Nov 2023 08:53:09 +0000
Message-ID: <240509.c1817791022@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1817791022
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a Nixpkgs issue, please take it to whoever maintains (or not) that docker image.

They should be locking the nixpkgs version they use inside the image rather than using the newest Nixpkgs.
We sometimes have incompatible changes and you must manually adjust for those.
