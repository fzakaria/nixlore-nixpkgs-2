From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.mutter: 43.3 -> 43.4
Date: Tue, 28 Mar 2023 02:25:48 +0000
Message-ID: <223106.c1486113970@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106#issuecomment-1486113970
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I do not think it makes our nixos tests fail. (if that is why you mention it)

Hmmm, it sounds like the problematic commit are the same https://gitlab.gnome.org/GNOME/mutter/-/commit/3ac82a58c51a5c8db6b49e89a1232f99c79644cc (by excluding this commit from e4d942f8aa725a7e561f13a2e4f51cb7a4acfbae the test pass for me).

Well I do imagine they are same issue, both that issue and the NixOS test are "stealing focus from Shell".
