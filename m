From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver.py: handle qemu process exit
Date: Sun, 09 Jan 2022 13:10:52 +0000
Message-ID: <129829.c1008295398@nixpkgs.nixlore.dev>
In-Reply-To: <129829@nixpkgs.nixlore.dev>
References: <129829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129829#issuecomment-1008295398
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test driver has been refactored since, and the broken pipe handling seems to have improved as well, but not throwing exceptions. In at least one case, such an exception would be unhelpful, as the VM is expected to close its handle, for example when shutting down.
Please open a new issue or PR if you're still experiencing issues. (Which has the benefit of better exposure compared to this one)
