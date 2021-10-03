From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-ui: add static assets
Date: Sun, 03 Oct 2021 05:53:11 +0000
Message-ID: <140345.c932868621@nixpkgs.nixlore.dev>
In-Reply-To: <140345@nixpkgs.nixlore.dev>
References: <140345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140345#issuecomment-932868621
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record I actually tried to use `install` however there is no way to create a missing directory and copy all the contents in one go. I couldn't find one. From what I could find, you have to do first `install -d` to create the missing folders and then you can use `install -D` to copy the directory into the target.
Since there was no way to do this in one go, I prefered to go with the more conventional mkdir and cp.
