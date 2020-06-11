From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: 0.10.3 -> 0.10.4
Date: Thu, 11 Jun 2020 16:32:33 +0000
Message-ID: <90142.c642793231@nixpkgs.nixlore.dev>
In-Reply-To: <90142@nixpkgs.nixlore.dev>
References: <90142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90142#issuecomment-642793231
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow missed that the original author is semi-maintaining his github repo at https://github.com/jbeverly/pam_ssh_agent_auth

I updated some issues there and added a PR for Eelco's multi-keyfile patch. I'll wait for a bit, hopefully he'll answer soon.

@edolstra it turns out that the segfault is due to using EDCSA keys
