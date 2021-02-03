From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 20:28:35 +0000
Message-ID: <100655.c772800961@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772800961
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the knowledge from testing these changes, i was able to rebase #102178 and add the mesa driver dependencies. can you test https://github.com/ashkitten/nixpkgs/tree/pressure-vessel on nvidia, @LuigiPiucco and @Oro? this should work without any changes to pressure-vessel, so make sure to verify integrity of game files for "steam linux runtime - soldier"
