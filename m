From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 04 Feb 2021 21:59:55 +0000
Message-ID: <100655.c773631226@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-773631226
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I can run games in Proton 5.13 (tried DDLC since that's small, free, and officially supported) using Steam packaged with https://github.com/LuigiPiucco/nixpkgs/tree/pressure-vessel. How are you all testing native, non-Proton games like Portal with it? Is there a way to force a game to run in Soldier as opposed to Scout?

I guess all that's left to do then, is see if we can remove the build dependencies on the graphics drivers and have it use `/run/opengl-driver{,-32}` instead?
