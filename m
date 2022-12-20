From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-podman-exporter: init at version 1.1.0
Date: Tue, 20 Dec 2022 03:07:52 +0000
Message-ID: <200087.c1358778967@nixpkgs.nixlore.dev>
In-Reply-To: <200087@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087#issuecomment-1358778967
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thank you for the review; comments have been addressed.

I've removed the nixos module from this PR at this time, changing it to just introducing the package.  There's some further tweaking required on the exporter's systemd to get it the right permissions to view podman data successfully, which I didn't realize in the earlier version.
