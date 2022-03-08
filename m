From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /home user folder permissions are not correct after nixos-install
Date: Tue, 08 Mar 2022 04:09:53 +0000
Message-ID: <122774.c1061385713@nixpkgs.nixlore.dev>
In-Reply-To: <122774@nixpkgs.nixlore.dev>
References: <122774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122774#issuecomment-1061385713
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea of enforcing 700 only works for human users, if you want to run a service like syncthing, and have your human user be a member of group syncthing to edit configuration/files etc. The 700 locks all group members out. Would be nice to be able to override this.
