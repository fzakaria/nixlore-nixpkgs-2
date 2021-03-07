From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to disable imagick in NextCloud
Date: Sun, 07 Mar 2021 23:44:10 +0000
Message-ID: <115279.c792376846@nixpkgs.nixlore.dev>
In-Reply-To: <115279@nixpkgs.nixlore.dev>
References: <115279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115279#issuecomment-792376846
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ouch, decisions based purely on a file ext is a behavior that sounds pretty broken to me :/

It's ok for what they do with it. It won't do double duty as a mitigation but I guess that was never intended.

> Optiobally disabling imagemagick and adjusting the config accordingly sounds reasonable to me, so feel free to file a PR. You can ping me for a review or if you need assistance with modifying the module :)

Thanks. Any suggestions on a name for the new option? Simply `services.nextcloud.imagemagick` ?

Should I add any tests for that? The existing tests only test three different configurations so adding one just for imagick seems like overkill. It should be quite easy though. If we want to test that previews actually aren't generated... Well, that's a different story. We would have to automate the web interface, for that. I think the existing tests are only testing the service, CLI and WebDAV.
