From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluez has a flaky test
Date: Thu, 18 Jun 2020 13:11:35 +0000
Message-ID: <91011.c646007425@nixpkgs.nixlore.dev>
In-Reply-To: <91011@nixpkgs.nixlore.dev>
References: <91011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91011#issuecomment-646007425
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that this happened on a nixpkgs rev from march, since it was a bisect: b5c1cb2e8a934980efa0c47e13da202f01b38f6b

bluez hasn't been updated since though and hydra indicates that some sort of failure (unclear what due to a restart) also happened on 2020-04-28.
