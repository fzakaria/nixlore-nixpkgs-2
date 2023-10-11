From: "dukeofcool199" <dukeofcool199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `prefetch-npm-deps` and `npmBuildPackage` fail to resolve npm dependencies
Date: Wed, 11 Oct 2023 15:21:27 +0000
Message-ID: <260331.c1757941871@nixpkgs.nixlore.dev>
In-Reply-To: <260331@nixpkgs.nixlore.dev>
References: <260331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260331#issuecomment-1757941871
X-GitHub-Login: dukeofcool199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the output from the mentioned commands

'curl'
```console
{
  "db_name": "registry",
  "engine": "couch_bt_engine",
  "doc_count": 4759724,
  "doc_del_count": 332,
  "update_seq": 47084306,
  "purge_seq": 0,
  "compact_running": false,
  "sizes": {
    "active": 103525805254,
    "external": 266248341972,
    "file": 104936349859
  },
  "disk_size": 104936349859,
  "data_size": 103525805254,
  "other": {
    "data_size": 266248341972
  },
  "instance_start_time": "1697013782795008",
  "disk_format_version": 7,
  "committed_update_seq": 47084305,
  "compacted_seq": 47056398,
  "uuid": "3a4ad341a4111dd254daa731f37b37ae"
}
```

getent
```console
2606:4700::6810:1c22 registry.npmjs.org
2606:4700::6810:223 registry.npmjs.org
2606:4700::6810:1822 registry.npmjs.org
2606:4700::6810:1e22 registry.npmjs.org
2606:4700::6810:1f22 registry.npmjs.org
2606:4700::6810:323 registry.npmjs.org
2606:4700::6810:1d22 registry.npmjs.org
2606:4700::6810:1922 registry.npmjs.org
2606:4700::6810:123 registry.npmjs.org
2606:4700::6810:23 registry.npmjs.org
2606:4700::6810:1a22 registry.npmjs.org
2606:4700::6810:1b22 registry.npmjs.org
```
