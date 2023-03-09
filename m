From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaFlags: should formatCapabilities depend on the order of elements of cudaCapabilities?
Date: Thu, 09 Mar 2023 14:31:23 +0000
Message-ID: <220344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220344
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the enhancement

Per https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119472034, a consensus on properties of `cudaFlags.formatCapabilities` should be reached -- namely, whether the output should be invariant with respect to the order of the elements of the `cudaCapabilities` argument. The age-old question: should order matter?

### Additional context

This is a followup from https://github.com/NixOS/nixpkgs/pull/218265.

### Notify maintainers

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220344
