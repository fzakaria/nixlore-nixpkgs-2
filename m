From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFHSEnv: use bubblewrap by default
Date: Tue, 11 Apr 2023 14:18:11 +0000
Message-ID: <225748.c1503451210@nixpkgs.nixlore.dev>
In-Reply-To: <225748@nixpkgs.nixlore.dev>
References: <225748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225748#issuecomment-1503451210
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully tested basic execution of all affected apps except for:

- arduino-core
- conda
- dropbox
- houdini
- vmware-workstation

Which I could not get to run with or without chrootenv.
