From: "illiusdope" <illiusdope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radarr fails to handle Gzip encoded requests
Date: Wed, 06 Apr 2022 18:42:41 +0000
Message-ID: <167506.c1090606695@nixpkgs.nixlore.dev>
In-Reply-To: <167506@nixpkgs.nixlore.dev>
References: <167506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167506#issuecomment-1090606695
X-GitHub-Login: illiusdope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came to report this.  It started after the zlib update for 21.11, however on the unstable channel it works again.  This suggests that some other library hasn't been updated for 21.11 (though I'm struggling to find it because both mono and radarr don't seem to have any recent updates in either branch).
