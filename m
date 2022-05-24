From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonraker: moved default options
Date: Tue, 24 May 2022 16:04:29 +0000
Message-ID: <173300.c1136116241@nixpkgs.nixlore.dev>
In-Reply-To: <173300@nixpkgs.nixlore.dev>
References: <173300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173300#issuecomment-1136116241
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can’t find any reference to `database_path` being moved in the linked document. Are you sure this has been changed?

> The ability to configure core components in the [server]section is now deprecated. When legacy items are detected in [server] a warning will be generated. It is crucially important to move configuration to the correct section as in the future it will be a hard requirement.

Previously they were in `[server]`, they are not anymore. I got a huge warning after I had updated Moonraker :p

EDIT: it was implemented in commit https://github.com/Arksine/moonraker/commit/ea25cce38fcd1ffba8ffd816a2b1ff59f5f497ba AFAIK.
