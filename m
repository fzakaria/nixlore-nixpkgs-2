From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra Maintenance: Complete. Please report issues here.
Date: Thu, 28 Jan 2021 14:30:20 +0000
Message-ID: <111017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111017
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting around 10:15 America/New_York, Hydra will be down for up to four hours while database migrations run. Specifically, the following PRs are being deployed:

* https://github.com/NixOS/hydra/pull/846 - BuildOutputs: index path with HASH
* https://github.com/NixOS/hydra/pull/847 - JobsetEvals: record evaluation errors
* https://github.com/NixOS/hydra/pull/848 - Normalize nixexpr{input,path} from builds to jobsetevals
* https://github.com/NixOS/hydra/pull/850 - Jobset -> JobsetEvals by JobsetEvals.jobset_id

These changes should improve query performance of the queue runner, and generally normalizes some denormalized data.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111017
