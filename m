From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to realize renderer of type 'GskGLRenderer' for surface 'GdkWaylandToplevel' on non-NixOS systems
Date: Wed, 04 Sep 2024 19:40:09 +0000
Message-ID: <244459.c2329834635@nixpkgs.nixlore.dev>
In-Reply-To: <244459@nixpkgs.nixlore.dev>
References: <244459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244459#issuecomment-2329834635
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this same crash with ghostty, here's some more clarity on what's happening and a potential fix: https://github.com/ghostty-org/ghostty/issues/2025#issuecomment-2269298880

You might need to override nixpkgs in the child's inputs and point them to your operating system's nixpkgs.
