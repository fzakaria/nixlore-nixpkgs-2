From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-Run should not depend on Steam
Date: Sat, 20 May 2023 03:30:51 +0000
Message-ID: <232640.c1555452721@nixpkgs.nixlore.dev>
In-Reply-To: <232640@nixpkgs.nixlore.dev>
References: <232640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232640#issuecomment-1555452721
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something else that bothers me is that steam-cmd requires steam-run and so steam-cmd pulls in an entire X desktop environment, steam-cmd is designed for hosting dedicated servers mostly so this is a waste of time, and precious disk space on a VPS.

IMHO steam-run should be spun out in to a separate non-steam thing and then extended to include the stuff needed for these different environments, I've seen it recommended for running FHS binaries in situations that have nothing to do with gaming, so it makes sense here to generalize it.
