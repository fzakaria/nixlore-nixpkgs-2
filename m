From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow passing a template config file to gitlab-runner register
Date: Mon, 09 Nov 2020 14:30:47 +0000
Message-ID: <103210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some options cannot be passed to gitlab-runner service, for example, the autoscaling periods, replacing off-peak-time configuration for the machine executor.

**Notify maintainers**
- @petabyteboy 
- @misuzu 
- @zowoq 
- @bgamari 

**Metadata**
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.gitlab-runner.services
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103210
