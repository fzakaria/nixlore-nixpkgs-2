From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LD_LIBRARY_PATH not set correctly,causing plasmasession to not start
Date: Thu, 08 Apr 2021 16:25:35 +0000
Message-ID: <118802.c815963883@nixpkgs.nixlore.dev>
In-Reply-To: <118802@nixpkgs.nixlore.dev>
References: <118802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118802#issuecomment-815963883
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please describe the problem in detail? What does it mean that plasmasession does not start? Do you see a blank screen, or you are returned to the login screen, or your computer reboots... etc.? Do you see any messages in the system log (`journalctl`)?

`LD_LIBRARY_PATH` should not be set like that on a running system, so knowing your workaround does not help me diagnose the problem.
