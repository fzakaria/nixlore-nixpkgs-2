From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.5.4 -> 1.6.0
Date: Thu, 15 Apr 2021 15:11:40 +0000
Message-ID: <119369.c820507469@nixpkgs.nixlore.dev>
In-Reply-To: <119369@nixpkgs.nixlore.dev>
References: <119369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119369#issuecomment-820507469
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 is that GitSHA needed for any functionality or output? I took a quick look and it seems it does impact the output of GetServerStatus and some versioning output: https://github.com/vmware-tanzu/velero/blob/e9c997839ebbb04688a88ffb981eeb74de51b380/pkg/cmd/cli/version/version_test.go#L53 

I was hoping the sha would be available in the src attribute, but didn't find it.
