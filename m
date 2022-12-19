From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localstack cannot be build
Date: Mon, 19 Dec 2022 08:15:43 +0000
Message-ID: <206818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206818
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build localstack

### Build log
```
Executing pipInstallPhase
/private/tmp/nix-build-python3.10-localstack-1.0.4.drv-0/source/dist /private/tmp/nix-build-python3.10-localstack-1.0.4.drv-0/source
Processing ./localstack-1.0.4-py3-none-any.whl
Requirement already satisfied: requests~=2.20 in /nix/store/xrfh060pqcks3dnr7hmzp115q404crr7-python3.10-requests-2.28.1/lib/python3.10/site-packages (from localstack==1.0.4) (2.28.1)
Requirement already satisfied: psutil<6.0.0,>=5.4.8 in /nix/store/jwnqc5xr1cng7is0kr6rr79crkr21q36-python3.10-psutil-5.9.2/lib/python3.10/site-packages (from localstack==1.0.4) (5.9.2)
Requirement already satisfied: semver>=2.10 in /nix/store/x285gn8s64vw80vpx51jlwr19k8aabj8-python3.10-semver-2.13.0/lib/python3.10/site-packages (from localstack==1.0.4) (2.13.0)
Requirement already satisfied: tailer>=0.4.1 in /nix/store/x9m1ji8snfnbji14412hypb4sbln3rbi-python3.10-tailer-0.4.1/lib/python3.10/site-packages (from localstack==1.0.4) (0.4.1)
Requirement already satisfied: cachetools~=5.0 in /nix/store/y1qjgszi64pk9j7rv9pjq19h6qxxw707-python3.10-cachetools-5.2.0/lib/python3.10/site-packages (from localstack==1.0.4) (5.2.0)
Requirement already satisfied: click>=7.0 in /nix/store/6djmns3c7xxrranrdmwnxhnflc04bx3l-python3.10-click-8.1.3/lib/python3.10/site-packages (from localstack==1.0.4) (8.1.3)
Requirement already satisfied: pyyaml>=5.1 in /nix/store/bnffi8h63hgf92s4wvd0k763d3kndxm6-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from localstack==1.0.4) (6.0)
Requirement already satisfied: apispec>=5.1.1 in /nix/store/a764sfjwcp1fvh0klzjfbvi9qhljnszp-python3.10-apispec-5.2.2/lib/python3.10/site-packages (from localstack==1.0.4) (5.2.2)
Requirement already satisfied: plux>=1.3.1 in /nix/store/yg7h89nhlp98nw0gn27vmr6m2p7x8q73-python3.10-plux-1.3.1/lib/python3.10/site-packages (from localstack==1.0.4) (1.3.1)
Requirement already satisfied: localstack-client>=1.31 in /nix/store/jfxxy0dgnk5hdlys1ahalrnljpvfiz19-python3.10-localstack-client-1.36/lib/python3.10/site-packages (from localstack==1.0.4) (1.36)
Requirement already satisfied: rich>=12.3.0 in /nix/store/jhg44633914hm0kym7fyyk9z7nrmn3vk-python3.10-rich-12.5.1/lib/python3.10/site-packages (from localstack==1.0.4) (12.5.0)
ERROR: Could not find a version that satisfies the requirement localstack-ext==1.0.4 (from localstack) (from versions: none)
ERROR: No matching distribution found for localstack-ext==1.0.4

error: builder for '/nix/store/j9d9psjd1fq2aa0x9b1ag1rar46np09f-python3.10-localstack-1.0.4.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: cachetools~=5.0 in /nix/store/y1qjgszi64pk9j7rv9pjq19h6qxxw707-python3.10-cachetools-5.2.0/lib/python3.10/site-packages (from localstack==1.0.4) (5.2.0)
       > Requirement already satisfied: click>=7.0 in /nix/store/6djmns3c7xxrranrdmwnxhnflc04bx3l-python3.10-click-8.1.3/lib/python3.10/site-packages (from localstack==1.0.4) (8.1.3)
       > Requirement already satisfied: pyyaml>=5.1 in /nix/store/bnffi8h63hgf92s4wvd0k763d3kndxm6-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from localstack==1.0.4) (6.0)
       > Requirement already satisfied: apispec>=5.1.1 in /nix/store/a764sfjwcp1fvh0klzjfbvi9qhljnszp-python3.10-apispec-5.2.2/lib/python3.10/site-packages (from localstack==1.0.4) (5.2.2)
       > Requirement already satisfied: plux>=1.3.1 in /nix/store/yg7h89nhlp98nw0gn27vmr6m2p7x8q73-python3.10-plux-1.3.1/lib/python3.10/site-packages (from localstack==1.0.4) (1.3.1)
       > Requirement already satisfied: localstack-client>=1.31 in /nix/store/jfxxy0dgnk5hdlys1ahalrnljpvfiz19-python3.10-localstack-client-1.36/lib/python3.10/site-packages (from localstack==1.0.4) (1.36)
       > Requirement already satisfied: rich>=12.3.0 in /nix/store/jhg44633914hm0kym7fyyk9z7nrmn3vk-python3.10-rich-12.5.1/lib/python3.10/site-packages (from localstack==1.0.4) (12.5.0)
       > ERROR: Could not find a version that satisfies the requirement localstack-ext==1.0.4 (from localstack) (from versions: none)
       > ERROR: No matching distribution found for localstack-ext==1.0.4
       >
       For full logs, run 'nix log /nix/store/j9d9psjd1fq2aa0x9b1ag1rar46np09f-python3.10-localstack-1.0.4.drv'.
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@jonringer

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - channels(shyim): `"darwin, home-manager, nix-darwin-modules"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206818
