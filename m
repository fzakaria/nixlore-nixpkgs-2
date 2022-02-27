From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 11:38:18 +0000
Message-ID: <161838.c1053527144@nixpkgs.nixlore.dev>
In-Reply-To: <161838@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#issuecomment-1053527144
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth thank you for reviewing the change.
The whole "ExecStop is taken from the new generation" is fixable but I won't do that until we agreed what to do with the other points you mentioned.
Running the service in the new environment is imo acceptable because it's only very short and it increases general service availability.
I do however not know each and every service in NixOS and I don't know if services could suffer from this behavior.

Do you have an alternative suggestion I can implement? If we don't come to an agreement I can redo this PR to only clean the code, add test cases, and add docs to at least have the current behavior properly specified and tested.
