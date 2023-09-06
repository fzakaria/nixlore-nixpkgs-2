From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for vscode-extensions.ms-vscode-remote.remote-containers
Date: Wed, 06 Sep 2023 10:14:14 +0000
Message-ID: <182397.c1708060495@nixpkgs.nixlore.dev>
In-Reply-To: <182397@nixpkgs.nixlore.dev>
References: <182397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182397#issuecomment-1708060495
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had/have the same UID remapping problem as well. Do you know of any workaround that doesn't require me to change my UID?

(When trying to debug this, I remember wondering why it didn't remap the UID. The extension code runs into a case where it decides "nothing to do", even though I would think it should actually do something.)
