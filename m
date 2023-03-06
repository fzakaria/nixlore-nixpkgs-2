From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Mon, 06 Mar 2023 07:50:22 +0000
Message-ID: <191911.r1325642449@nixpkgs.nixlore.dev>
In-Reply-To: <191911@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#pullrequestreview-1325642449
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great! I've tried it in a VM and it works well!

In addition to adding the options we discussed offline, I only have two very minor nitpicks: as it's technically a service, it should be in the `services` options category and the service description should be a short description of the program it's running.
