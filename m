From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow `Cutter` to use Python plugins
Date: Fri, 23 Oct 2020 23:22:03 +0000
Message-ID: <101511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101511
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One cannot use Python plugins with [`radare2-cutter`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/radare2/cutter.nix).

As stated in [their documentation](https://cutter.re/docs/plugins):
> The support for Python plugins is only available if Cutter was built with the options CUTTER_ENABLE_PYTHON and CUTTER_ENABLE_PYTHON_BINDINGS enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101511
