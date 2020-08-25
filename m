From: "Poetastrophe" <Poetastrophe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Akregator bug: Plugin library 'kde_grantlee_plugin' not found.
Date: Tue, 25 Aug 2020 09:06:01 +0000
Message-ID: <96255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96255
X-GitHub-Login: Poetastrophe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The news aggregator will not show the content of any news-feed, and will instead report the error in the title.

**To Reproduce**
`$ nix-shell -p akregator`
`$ akregator`
then click on any news-feed.

**Expected behavior**
To see the content of the news-feed

**Screenshots**
![kdeplugin](https://user-images.githubusercontent.com/17691932/91154862-55750e00-e6c2-11ea-8113-3a0e19a8a295.png)

**Notify maintainers**

@vandenoever

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.03.1998.93b68c7cc5a (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(chris): `"home-manager"`
 - channels(root): `"nixos-20.03.1998.93b68c7cc5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96255
