From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update intel-compute-runtime
Date: Fri, 22 Oct 2021 13:14:24 +0000
Message-ID: <142566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142566
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist
- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`intel-compute-runtime`,

current version: 20.34.17727
desired version: 21.42.21270

###### Notify maintainers
maintainers: @gloaming 

###### Note for maintainers
The packages version is quite old and doesn't work properly on 11th gen cpus. There are also other PR which are interwoven with this such as: https://github.com/NixOS/nixpkgs/pull/130127

And also an issue that might be related https://github.com/NixOS/nixpkgs/issues/131817.

To update this properly I think we need to update at least the following packages:

`spirv-llvm-translator`, `opencl-clang`, `intel-graphics-compiler` and `intel-compute-runtime`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142566
