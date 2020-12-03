From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 11:56:08 +0000
Message-ID: <105709.c737896238@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-737896238
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose it's not overrideable via makeFlags = [ ]; because its a recursive make?

I didn't pass the plugin directory via makeFlags because there are potentially more plugin packages than just symbiflow-yosys-plugins. So I symlinked the plugins array into symbiflow-yosys.
