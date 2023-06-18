From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: increase default value of vm.max_map_count
Date: Sun, 18 Jun 2023 12:38:50 +0000
Message-ID: <238412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238412
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Applications are starting to allocate more times than allowed by the default value of vm.max_map_count, 65530.

For instance, this situation arises in applications such as Ryujinx (https://github.com/Ryujinx/Ryujinx/pull/4702) and newer Windows games like Hogwarts Legacy (https://github.com/HansKristian-Work/vkd3d-proton/issues/1420).

SteamOS has already addressed this matter by augmenting the aforementioned value, while Fedora intends to implement the same modification in Fedora 39 (https://www.phoronix.com/news/Fedora-39-Max-Map-Count-Approve, https://fedoraproject.org/wiki/Changes/IncreaseVmMaxMapCount).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238412
