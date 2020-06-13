From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging requests: SimpleHelp {Technician, Server}
Date: Sat, 13 Jun 2020 19:45:08 +0000
Message-ID: <90253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90253
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
> Remote support software for a one time purchase with no subscription.

This is an application/service we use for machines provisioned to customers to allow us to easily manage and access said devices.

It is packaged using JWrapper, which has made it significantly harder to package, at least from what we've tried so far.

A few requirements I am aware:
- We would need to use `requireFile`, due to the commercial nature of the package
- We would need to account for multiple applications
  - SimpleHelp Server
  - SimpleHelp Technician
- The applications (or maybe just technician) come with offline and online variants
  - The [offline variant](https://simple-help.com/integration-guide-and-apis) is likely what we would need to use:
    > offline - the offline standalone is a larger executable that contains all essential and optional components. Here nothing is downloaded on demand.

Not entirely sure if it is practical to get this packaged for nixpkgs, but it would certainly help.

cc @addict3d

**Metadata**

* homepage URL:https://simple-help.com/
* source URL: N/A
* application URL: https://simple-help.com/previous-releases
* license: N/A / Commercial
* platforms: 
  - SimpleHelp: unix, Linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90253
