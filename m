From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some .NET packages depend on SDK-specific nugets
Date: Wed, 14 Jun 2023 15:36:57 +0000
Message-ID: <237779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237779
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some .NET packages depend on SDK-specific nugets, requiring updates when the SDK is updates,
as seen in https://github.com/NixOS/nixpkgs/pull/237602

- [x] `tone` - should be fixed by https://github.com/NixOS/nixpkgs/pull/233422
- [x] `space-station-14-launcher` - https://github.com/NixOS/nixpkgs/pull/239236

### Expected behavior
SDK-specific nugets should not be included in `deps.nix`

### Notify maintainers
@mdarocha

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237779
