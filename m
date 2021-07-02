From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LBRY will not start because of permission error
Date: Fri, 02 Jul 2021 15:18:13 +0000
Message-ID: <119933.c873075687@nixpkgs.nixlore.dev>
In-Reply-To: <119933@nixpkgs.nixlore.dev>
References: <119933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119933#issuecomment-873075687
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, this file is made at first run. The install script does not even have access to user directories, so a fix may not be possible on our end.
