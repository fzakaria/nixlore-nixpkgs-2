From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Github runner v2.296.2 failing
Date: Thu, 29 Sep 2022 11:35:00 +0000
Message-ID: <193507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193507
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I did:

```ShellSession
export RUNNER_ROOT=`pwd`
./result/bin/config.sh --unattended --disableupdate --work "$(mktemp -d)" --url 'https
://github.com/user/repo' --token "ADS7XXXXXXXXXXXXXXXXXXXXXXXXX" --name "selfhosted-test" --replace
# Make sure RUNNER_ROOT is still set
./result/bin/runsvc.sh
```

_Originally posted by @veehaitch in https://github.com/NixOS/nixpkgs/issues/158970#issuecomment-1038809977_

>Http response code: NotFound from 'POST https://api.github.com/actions/runner-registration'
{"message":"Not Found","documentation_url":"https://docs.github.com/rest"}
Response status code does not indicate success: 404 (Not Found).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193507
