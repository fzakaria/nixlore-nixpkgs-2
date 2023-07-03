From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: allow distributed nodes
Date: Mon, 03 Jul 2023 20:14:54 +0000
Message-ID: <241338.c1619099828@nixpkgs.nixlore.dev>
In-Reply-To: <241338@nixpkgs.nixlore.dev>
References: <241338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241338#issuecomment-1619099828
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried your changes and it succesfully evaluates, depending on the configuration, appends either the list of endpoints or path(s) correctly in the minio service file and creates the correct entries in tmpfiles, as far as i can tell.
