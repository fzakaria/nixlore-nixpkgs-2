From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Thu, 16 Jun 2022 19:38:56 +0000
Message-ID: <175919.c1158063522@nixpkgs.nixlore.dev>
In-Reply-To: <175919@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#issuecomment-1158063522
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ofborg still fails. Going to check in the next few days, why exactly. Misinterpreted the error last time, looking at https://logs.nix.ci/?key=nixos/nixpkgs.175919&attempt_id=b70e7150-e264-45fa-bee5-0f132589b469 it seems like some device attestation related stuff or so breaks in the ci. The test passes locally for me :shrug: 

EDIT: probably related to https://github.com/NixOS/nixpkgs/pull/176916 which ofborg already has, but don't locally.
