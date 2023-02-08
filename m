From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-virtio erased
Date: Wed, 08 Feb 2023 08:59:07 +0000
Message-ID: <211106.c1422252025@nixpkgs.nixlore.dev>
In-Reply-To: <211106@nixpkgs.nixlore.dev>
References: <211106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211106#issuecomment-1422252025
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll gladly help you with your problem but there isn't anything for Nixpkgs to do here because the "issue" is on your end. This is a question, not an issue. That's why I closed this. 

The discourse would be the more appropriate place to discuss this.

You need to explicitly reference win-virtio in your system closure somewhere so that you have a stable path to it rather than a store path.  

Which derivation is the file you need to reference in? What's the concrete content of said derivation?
