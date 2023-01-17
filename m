From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-virtio erased
Date: Tue, 17 Jan 2023 08:59:15 +0000
Message-ID: <211106.c1385049514@nixpkgs.nixlore.dev>
In-Reply-To: <211106@nixpkgs.nixlore.dev>
References: <211106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211106#issuecomment-1385049514
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the path and how did you set it?

Only things that are (transitively) depended on by a path with a gc-root on it (such as things in your system closure) will be preserved by garbage collecion.
