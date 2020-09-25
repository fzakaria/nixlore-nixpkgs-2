From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:48:25 +0000
Message-ID: <98769.c699035898@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699035898
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was talking about adding a rule to move the directory to devdoc to multiple-outputs setup hook. That would affect packages other than GStreamer, which could use hotdoc for user documentation. And the directory name sounds pretty generic so other projects could install there to.

Compared to previous GNOME packages that used `share/gtk-doc` for development documentation and `share/help` for end-user documentation.
