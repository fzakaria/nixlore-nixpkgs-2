From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ansible 2.10 fails to parse existing playbook
Date: Thu, 19 Nov 2020 16:57:05 +0000
Message-ID: <104295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104295
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It seems somehow the 2.10 package has regressed and stopped to parse an existing playbook. Reverting back to 2.9 "fixes" the issue.

**Error**

```
ERROR! couldn't resolve module/action 'authorized_key'. This often indicates a misspelling, missing collection, or incorrect module path.

The error appears to be in '/home/otavio/src/yocto-aws-ec2-provisioning/provisioners/ansible/playbook.yml': line 9, column 7, but may
be elsewhere in the file depending on the exact syntax problem.

The offending line appears to be:


    - name: set authorized keys for "ubuntu" user
      ^ here
```

**Maintainers**

- @joamaki 
- @costrouc  
- @hexa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104295
