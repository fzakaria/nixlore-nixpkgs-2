From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 18 Feb 2025 19:48:28 +0000
Message-ID: <225743.c2666790307@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2666790307
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chess-seventh even if it worked before with the out of tree driver, this newer version of the same driver, that is in tree, has major refactors. And many IPU6 cameras that worked with the older out of tree version does not work right now. Including the Lenovo ThinkPad X1 Carbon Gen 12. 

While the sensors, or other components are similar between laptops, one of the major things that are different is the glue logic, read more about this version of the driver here https://hansdegoede.dreamwidth.org/29233.html

For your laptop specifically https://bugzilla.redhat.com/show_bug.cgi?id=2333387
