From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.31
Date: Fri, 02 Jul 2021 20:28:28 +0000
Message-ID: <128540.c873241515@nixpkgs.nixlore.dev>
In-Reply-To: <128540@nixpkgs.nixlore.dev>
References: <128540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128540#issuecomment-873241515
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask what bug? As for testing the PR, the pw tracking issue #102547 has instructions for that in the OP.

The db is used for disabling known unsupported/broken features on certain bluetooth devices. We really should support at least easily adding quirks to the db so users can disable things for new devices without waiting for an upstream update.
