From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 23 Aug 2022 14:42:09 +0000
Message-ID: <137003.r1082232106@nixpkgs.nixlore.dev>
In-Reply-To: <137003@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#pullrequestreview-1082232106
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I successfully tested this PR by using it to deploy a Jitsi Meet instance with Jigasi configured to run transcription using the newly packaged Vosk service: https://github.com/NixOS/nixpkgs/pull/186917/
This required updating the jigasi package to the latest version, fixing the jigasi module to implement the `services.jigasi.config` option and rebasing everything to master. I've added those changes as comments in this review. Here are all the combined commits that were needed for jigasi/vosk transcription to work: https://github.com/NixOS/nixpkgs/compare/master...cleeyv:nixpkgs:transcription
