From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi-meet / jicofo uses old config file sip-communicator.properties (breaks secure domain auth)
Date: Tue, 19 Oct 2021 02:35:30 +0000
Message-ID: <141641.c946316552@nixpkgs.nixlore.dev>
In-Reply-To: <141641@nixpkgs.nixlore.dev>
References: <141641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141641#issuecomment-946316552
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on trying to get secure domain auth to work for a bit, though I keep running into an error ```CONFERENCE FAILED: conference.authenticationRequired``` for some reason before I even get to add a moderator's credentials. I've made some local changes to the jicofo module to allow writing a ```jicofo.conf``` file but I've got to test some things and consider some other modules before I make a PR for it which I'll try to do tomorrow.

I'd be interested in seeing your configuration and would be willing to try to reproduce the error and use it as a test to see if my ```jicofo.conf``` option could fix it for you. I've also have been trying to go through tutorials and blogs stating how to setup the auth but haven't found anything to address my issues so perhaps your configs could give a new perspective.
